From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icm: init at 0.10.49
Date: Thu, 14 May 2026 16:52:09 +0000
Message-ID: <519959.rc3242916829@nixpkgs.nixlore.dev>
In-Reply-To: <519959.rc3242846974@nixpkgs.nixlore.dev>
References: <519959@nixpkgs.nixlore.dev> <519959.rc3242846974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519959#discussion_r3242916829
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icm/package.nix b/pkgs/by-name/ic/icm/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # Use system OpenSSL instead of vendoring it
> +    OPENSSL_NO_VENDOR = "1";
> +    # Point ort (ONNX Runtime bindings) at the system library
> +    ORT_STRATEGY = "system";
> +    ORT_LIB_LOCATION = "${lib.getLib onnxruntime}/lib";
> +  };
> +
> +  doCheck = !stdenv.isDarwin;

Because it's only the tests that fail on Darwin - you can run `icm` without the embeddings functionality.

Other things in nixpkgs that use `onnxruntime` such as `magika-cli` just mark Darwin as broken.
