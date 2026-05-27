From: "mpleune-prattmiller" <mpleune-prattmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.fetchCargoVendor: set a custom User-Agent
Date: Wed, 27 May 2026 19:36:36 +0000
Message-ID: <512735.c4558034246@nixpkgs.nixlore.dev>
In-Reply-To: <512735@nixpkgs.nixlore.dev>
References: <512735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512735#issuecomment-4558034246
X-GitHub-Login: mpleune-prattmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into this through a debugging hole form importCargoLock, which was using fetchurl with a `curl/*` user agent for `https://crates.io/api/v1/crates/buddy_system_allocator/0.10.0/download`. Seems like crates.io is blocking any user agent that starts with "curl" for me. Also blocking empty user agents. I can set it to random text and get through.

Also confusing, when using older curl (nixpkgs from a few months ago, `8.17.0` I get a `curl: (22) SSL certificate OpenSSL verify result: self-signed certificate in certificate chain (19)` error, even though changing only the user agent with an overlay hack fixes it! also using newer curl (`8.19.0`) causes the real 403 error to show up. That's crazy...

Should we also patch `importCargoLock`? 

Here is the overlay I am using for now:

```
final: prev:
let
  lib = prev.lib;

  rewriteFetchurlUserAgent = args:
    let
      drv = prev.fetchurl args;
    in
    lib.overrideDerivation drv (
      old:
      let
        originalArgs = old.args or [ ];
        originalBuilderScript = builtins.elemAt originalArgs 2;
        patchedBuilderScript = prev.writeText "fetchurl-builder-user-agent.sh" (
          builtins.replaceStrings
            [
              ''--user-agent "curl/$curlVersion Nixpkgs/$nixpkgsVersion"''
            ]
            [
              ''--user-agent "nixpkgs-fetchurl/$nixpkgsVersion"''
            ]
            (builtins.readFile originalBuilderScript)
        );
      in
      {
        args = (lib.take 2 originalArgs) ++ [ patchedBuilderScript ] ++ (lib.drop 3 originalArgs);
      }
    );
in
{
  fetchurl = rewriteFetchurlUserAgent;
}
```
