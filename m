From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: 1.131.1 -> 1.131.2
Date: Wed, 18 Mar 2026 02:48:23 +0000
Message-ID: <500869.rc2950551175@nixpkgs.nixlore.dev>
In-Reply-To: <500869.patch.f4936dbc3172@nixpkgs.nixlore.dev>
References: <500869@nixpkgs.nixlore.dev> <500869.patch.f4936dbc3172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500869#discussion_r2950551175
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix

```suggestion
    export PATH="${
      lib.makeBinPath [
        coreutils
        curl
        jq
        nix-update
      ]
    }"
```
The previous `getBin`s are actually incorrect (should have be `$(getBin curl}/bin`). See failing updater log here: https://nixpkgs-update-logs.nix-community.org/pulsar/2026-03-11.log
