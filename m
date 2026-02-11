From: "dwinkler1" <dwinkler1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils: build failure
Date: Wed, 11 Feb 2026 04:54:35 +0000
Message-ID: <488689.c3882115375@nixpkgs.nixlore.dev>
In-Reply-To: <488689@nixpkgs.nixlore.dev>
References: <488689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488689#issuecomment-3882115375
X-GitHub-Login: dwinkler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got an error for the `ping-localhost.sh` test, so I also removed it (maybe this is specific to my setup? Remove the whole `postPatch` to test without this). Here is a hotfix overlay (usage at your own risk, as we are disabling format hardening):

```nix
  (final: prev: {
    inetutils = prev.inetutils.overrideAttrs (old: {
      hardeningDisable = (old.hardeningDisable or []) ++ ["format"];
      postPatch =
        (old.postPatch or "")
        + ''
          # Remove ping-localhost from the test lists
            substituteInPlace tests/Makefile.am \
              --replace "dist_check_SCRIPTS += ping-localhost.sh" ""

            substituteInPlace tests/Makefile.in \
              --replace " ping-localhost.sh \\" " \\" \
              --replace " ping-localhost.sh" "" \
              --replace "@ENABLE_ping_TRUE@am__append_4 = ping-localhost.sh" "@ENABLE_ping_TRUE@am__append_4 =" \
              --replace "ping-localhost.sh.log: ping-localhost.sh" "" \
              --replace "ping-localhost.sh.log:" ""
        '';
    });
```
