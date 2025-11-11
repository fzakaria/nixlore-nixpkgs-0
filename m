From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shader-slang: 2025.21.1 -> 2025.22, add test for creating executables
Date: Tue, 11 Nov 2025 16:55:30 +0000
Message-ID: <460184.r3449015878@nixpkgs.nixlore.dev>
In-Reply-To: <460184@nixpkgs.nixlore.dev>
References: <460184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460184#pullrequestreview-3449015878
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the test itself seems to build fine, but running nixpkgs-review on this on darwin gives me:

```
review-shell> /nix/store/f8ja9sjjy3jrvrp3nsb2v3qp71m1jji4-stdenv-darwin/setup: line 855: source: /nix/store/zbycr379vphfcyj8glcg9glxgk7ipcf8-compile-hello-world: cannot execute binary file
```

Which is odd, because if I check that store path myself:

```
❯ file /nix/store/zbycr379vphfcyj8glcg9glxgk7ipcf8-compile-hello-world
/nix/store/zbycr379vphfcyj8glcg9glxgk7ipcf8-compile-hello-world: Mach-O 64-bit executable arm64

❯ /nix/store/zbycr379vphfcyj8glcg9glxgk7ipcf8-compile-hello-world
Hello, world!
```
