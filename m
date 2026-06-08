From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Mon, 08 Jun 2026 14:17:41 +0000
Message-ID: <525997.rc3373904091@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3373904091
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  pythonImportsCheck = [ "prototext_codec_lib" ];
> +
> +  meta = {
> +    description = "Lossless protobuf decoder Python extension (PyO3)";
> +    homepage = "https://github.com/ThalesGroup/prototools";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ douzebis ];
> +  };

Like `fdp-scan`, this derivation produces a Unix shared library and uses Unix shell conventions (and explicitly handles Linux/macOS only). Adding `meta.platforms = lib.platforms.unix;` will avoid unsupported-platform breakage.
