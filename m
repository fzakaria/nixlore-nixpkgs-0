From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openvpn
Date: Sun, 07 Sep 2025 19:13:47 +0000
Message-ID: <439299.c3263982813@nixpkgs.nixlore.dev>
In-Reply-To: <439299@nixpkgs.nixlore.dev>
References: <439299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439299#issuecomment-3263982813
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I encountered the same issue. In my situation, pinning the version to 2.6.14 helped:~

```nix
  patchedOpenvpn = openvpn.overrideAttrs (old: {
    patches =
      old.patches or [ ]
  });

```

Related PR: #439308 

Edit: this did not actually resolve my issue because the binary seems missing.. WIP

Edit 2: I managed to get this to work by prepending `old.patches`. Not prepending this caused the same build errors as found in OP.
