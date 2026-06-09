From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototools: init at 0.2.0
Date: Tue, 09 Jun 2026 05:36:19 +0000
Message-ID: <525997.rc3378155764@nixpkgs.nixlore.dev>
In-Reply-To: <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
References: <525997@nixpkgs.nixlore.dev> <525997.patch.d5a18920720a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525997#discussion_r3378155764
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prototext-codec/default.nix b/pkgs/development/python-modules/prototext-codec/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    cp ${prototoolsFixtures}/descriptor.pb     prototext/fixtures/prebuilt/
> +    cp ${prototoolsFixtures}/knife.pb          prototext/fixtures/prebuilt/
> +    cp ${prototoolsFixtures}/enum_collision.pb prototext/fixtures/prebuilt/
> +    cargo build --release --lib -p prototext_codec_lib \
> +      --offline \
> +      --frozen
> +    runHook postBuild
> +  '';

Similar to fdp-scan: pytestCheckHook runs tests in checkPhase before installPhase, but the extension is only copied into site-packages in installPhase. If the tests import `prototext_codec_lib`, they will likely fail because the built shared library isn’t on PYTHONPATH yet. Fix by making the built extension importable during checkPhase (preCheck: symlink/copy the built artifact into the Python package directory + set PYTHONPATH), or run pytest in installCheckPhase after installation into $out.
