From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jactionlint: init at 2.3.0
Date: Mon, 19 Oct 2026 22:48:25 +0000
Message-ID: <572363.rc4319649265@nixpkgs.nixlore.dev>
In-Reply-To: <572363.patch.f0bba4dd16c4@nixpkgs.nixlore.dev>
References: <572363@nixpkgs.nixlore.dev> <572363.patch.f0bba4dd16c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572363#discussion_r4319649265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jactionlint/package.nix b/pkgs/by-name/ja/jactionlint/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +        # Golden fixtures embed a zlib-compressed link; the compressed bytes vary by Go version
> +        "TestMainGenerateOK"
> +        "TestMainCheckOK"
> +        "TestMainCheckQuietOK"
> +        "TestUpdateOK"
> +        # Golden fixtures expect the fallback "(devel)" version, but ldflags above sets a real one
> +        "TestLinterFormatErrorMessageInSARIF"
> +        "TestNoFixGoldens"

Another one:

```
  jactionlint> ok         github.com/jdx/jactionlint/v2   60.046s
  jactionlint> ok         github.com/jdx/jactionlint/v2/internal/runscript        0.123s
  jactionlint> ok         github.com/jdx/jactionlint/v2/scripts/check-checks      0.081s
  jactionlint> ok         github.com/jdx/jactionlint/v2/scripts/fix-corpus        0.003s
  jactionlint> --- FAIL: TestFetchError (0.00s)
  jactionlint>     --- FAIL: TestFetchError/not_found (0.00s)
  jactionlint>         main_test.go:160: unexpected error: could not fetch https://raw.githubusercontent.com/jdx/jactionlint/main/this-file-does-not-exist.txt: Get "https://raw.githubusercontent.com/jdx/jactionlint/main/this-file-does-not-exist.txt": dial tcp: lookup raw.githubusercontent.com on [::1]:53: read udp [::1]:50358->[::1]:53: read: connection refused
  jactionlint>             : https://raw.githubusercontent.com/jdx/jactionlint/main/this-file-does-not-exist.txt
  jactionlint> FAIL
  jactionlint> FAIL       github.com/jdx/jactionlint/v2/scripts/generate-availability     0.013s
  jactionlint> FAIL
```
