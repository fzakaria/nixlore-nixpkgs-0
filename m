From: "HugoMartel" <HugoMartel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocqide & rocqide-server packages
Date: Mon, 28 Sep 2026 08:18:02 +0000
Message-ID: <544993.rc4119960461@nixpkgs.nixlore.dev>
In-Reply-To: <544993.rc4119573127@nixpkgs.nixlore.dev>
References: <544993@nixpkgs.nixlore.dev> <544993.rc4119573127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544993#discussion_r4119960461
X-GitHub-Login: HugoMartel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocq-modules/rocqide-server/default.nix b/pkgs/development/rocq-modules/rocqide-server/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +      || rocq-core.version == "dev"
> +    then
> +      {
> +        # Don't use a hash since we can't pin a particular commit if we choose
> +        # to build the upstream `master` branch of Rocq.
> +        version = "dev"; # Same behavior as in rocq-core
> +        src = (rocq-core.override { version = "master"; }).src;
> +      }

Would you prefer something like this?

```nix
    inherit version;
    defaultVersion =
      let
        case = case: out: { inherit case out; };
      in
      with lib.versions;
      lib.switch rocq-core.version [
        (case (range "9.3" "9.3") "9.3.0")
        (case (range "9.2" "9.2") "9.2.0")
        (case (range "9.1" "9.1") "9.1.1")
        (case (range "9.0" "9.0") "9.0.1")
      ] null;
    releaseRev = v: "V${v}";

    release = {
      "9.0.1".sha256 = rocqPackages_9_0.rocq-core.src.hash;
      "9.1.1".sha256 = rocqPackages_9_1.rocq-core.src.hash;
      "9.2.0".sha256 = rocqPackages_9_2.rocq-core.src.hash;
      "9.3.0".sha256 = rocqPackages_9_3.rocq-core.src.hash;
    };
```

NB: I didn't check if that code worked
