From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: built binaries are not PIEs
Date: Sun, 15 Nov 2026 01:54:06 +0000
Message-ID: <582185.c6887582716@nixpkgs.nixlore.dev>
In-Reply-To: <582185@nixpkgs.nixlore.dev>
References: <582185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582185#issuecomment-6887582716
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @LunNova -- if you don't mind, there's one specific thing I've found that I'd love to pick your brain over. I've found a way to use the `GO_LDSO` environment variable in `buildGoModule` to allow Go to correctly set the dynamic loader when cross-compiling with PIE, like how I believe you originally wanted it to do when you wrote the compiler patch. However, I've also found the [`-I`](https://pkg.go.dev/cmd/link) ldflag, which allows us to just tell Go's linker which dynamic loader to use. In my testing it also doesn't seem to apply when the linker would usually choose it to be statically linked, so, seems perfect to me. Do you recall any particular reason from then to have a patch instead of using that flag? Thanks :D
