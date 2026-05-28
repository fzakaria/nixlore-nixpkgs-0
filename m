From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs-lib/formats: reimplement toml.generate with Rust
Date: Thu, 28 May 2026 07:54:37 +0000
Message-ID: <513796.rc3316192351@nixpkgs.nixlore.dev>
In-Reply-To: <513796.patch.701d8bd46b52@nixpkgs.nixlore.dev>
References: <513796@nixpkgs.nixlore.dev> <513796.patch.701d8bd46b52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513796#discussion_r3316192351
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/json2x/Cargo.toml b/pkgs/pkgs-lib/formats/json2x/Cargo.toml
> @@ -0,0 +1,23 @@
> [...]
> +
> +[dependencies]
> +anyhow = "1.0.102"
> +serde_json = "1.0.149"
> +
> +[dependencies.clap]
> +version = "4.6.1"
> +features = ["derive", "unicode"]

in a case closure size may be a concern we could replace this with `argh`. you would loose the unicode parsing which maybe important for these reasons https://github.com/clap-rs/clap/discussions/5436#discussioncomment-8962502.

in my local test the binary size went from 872K to 4.0K
