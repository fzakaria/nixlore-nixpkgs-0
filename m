From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/cockpit: plugins python versions collision
Date: Tue, 03 Feb 2026 19:22:53 +0000
Message-ID: <486590.c3843201380@nixpkgs.nixlore.dev>
In-Reply-To: <486590@nixpkgs.nixlore.dev>
References: <486590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486590#issuecomment-3843201380
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An overlay like this should work as a temporary workaround:

```nix
final: prev: {
  cockpit = prev.cockpit.override {
    python3Packages = final.python312Packages;
  };
}
```

Or alternatively just set it as the Cockpit package:

```nix
{
  services.cockpit.package = pkgs.cockpit.override {
    python3Packages = pkgs.python312Packages;
  };
}
```
