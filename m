From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Sat, 15 Nov 2025 19:22:30 +0000
Message-ID: <460095.c3536800209@nixpkgs.nixlore.dev>
In-Reply-To: <460095@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#issuecomment-3536800209
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Got burned by macOS's lack of a true sandbox again. So, the issue is that there are `build.rs` files in dependent crates like this: https://github.com/lindera/lindera/blob/v0.43.1/lindera-ipadic/build.rs#L14. So obviously those URLs need to be substituted for Nix store URLs. Do you by chance know during which phase that would need to happen with `buildPgrxExtension`? I'm poking around and can't seem to find a phase in which `vendor` or something similar is introspectable.

**EDIT**: never mind, I believe I've resolved the core issue here and am currently working out the details
