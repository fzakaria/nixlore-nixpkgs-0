From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: Infinite Crash loop
Date: Tue, 31 Mar 2026 19:36:33 +0000
Message-ID: <502836.c4164996219@nixpkgs.nixlore.dev>
In-Reply-To: <502836@nixpkgs.nixlore.dev>
References: <502836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502836#issuecomment-4164996219
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just created a PR for this at #505431. In the meantime, I've written an [overlay](https://nixos.org/manual/nixpkgs/unstable/#chap-overlays) people can apply to sort things; either copy it from the below or &ndash; for flakes users &ndash; add `github:me-and/nixcfg#overlays.syncthing` to your list of overlays.
```nix
final: prev:
let
  inherit (final) lib;

  patch = final.fetchpatch {
    url = "https://github.com/quic-go/quic-go/commit/8bfbd717c8379913493f3d6a80a09eb901420030.patch";
    hash = "sha256-ULNJ7j9/VKHpZK7m2O6jTeXk+xvpED03TE0xPdlAQZ0=";
    stripLen = 1;
    extraPrefix = "vendor/github.com/quic-go/quic-go/";
  };

  overrideSyncthing =
    syncthing:
    syncthing.overrideAttrs (prevAttrs: {
      passthru = prevAttrs.passthru // {
        overrideModAttrs = lib.composeExtensions prevAttrs.passthru.overrideModAttrs (
          finalModAttrs: prevModAttrs: {
            postBuild = ''
              patch -p1 <${patch}
            '';
          }
        );
      };
      vendorHash = "sha256-QTnVVsBDqnpup2PBxTMYh0UkhZ7e2Nh/lF83JU5h6K8=";
    });
in
{
  syncthing = overrideSyncthing prev.syncthing;
  syncthing-discovery = overrideSyncthing prev.syncthing-discovery;
  syncthing-relay = overrideSyncthing prev.syncthing-relay;
}
```
