From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1: specify CPE identifier where applicable
Date: Tue, 01 Sep 2026 11:05:57 +0000
Message-ID: <558401.rc3903469279@nixpkgs.nixlore.dev>
In-Reply-To: <558401@nixpkgs.nixlore.dev>
References: <558401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558401#discussion_r3903469279
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/default.nix
> @@ -7,6 +7,24 @@
> [...]
> +    edition = "*";
> +    sw_edition = "*";
> +    target_sw = "*";
> +    target_hw = "*";
> +    language = "*";
> +    other = "*";
> +    update = "*";
> +  };

How exactly is this different from e.g.:
```suggestion
  gstreamerCpeParts = version: (lib.meta.cpeFullVersionWithVendor "gstreamer" version) // {
    product = "gstreamer";
  };
```
?

Again, i am not exactly familiar with our CPE tooling, but i understand blank fields will be extended as `*`. This may even be short enough to copy the CPE generation method around. I understand scoped packages are a little frowned upon, more monstrosities in `callPackage` may not be a good idea.

Alternatively, it may make sense to add the `gstreamerCpeParts` function as a `gst_all_1.gstreamer.passthru.gstreamerCpeParts` which others call from `gstreamer` instead of relying on that being passed in as top-level arg.

That is to say, this all *works*, but these inherit monstrosities don't sit quite right with me.
