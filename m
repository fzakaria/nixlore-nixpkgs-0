From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: build failure (regression) on aarch64-darwin
Date: Sun, 10 Aug 2025 08:57:55 +0000
Message-ID: <431464.c3172482855@nixpkgs.nixlore.dev>
In-Reply-To: <431464@nixpkgs.nixlore.dev>
References: <431464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431464#issuecomment-3172482855
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Eveeifyeve](https://github.com/Eveeifyeve) `go version go1.24.5 darwin/arm64`
> 
> But I might have found the actual issue, the build just needs a newer SDK. Adding `apple-sdk_15` to `buildInputs` seems to fix it for me. Nothing older worked.
> 
> I also noticed that these environment variables don't match the Ollama [release workflow](https://github.com/ollama/ollama/blob/main/.github/workflows/release.yaml?rgh-link-date=2025-08-10T08%3A27%3A51.000Z) (they don't seem to affect the build, though):
> 
> ```
> CGO_CPPFLAGS = "-mmacosx-version-min=11.3";
> CGO_CFLAGS = "-O3";
> CGO_CXXFLAGS = "-O3";
> ```

Just testing with adding a newer sdk seems to fix this issue still testing running models.
