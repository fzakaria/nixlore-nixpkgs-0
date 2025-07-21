From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Release builds of Rust packages on x86_64-darwin exhibit incorrect behavior
Date: Mon, 21 Jul 2025 10:42:56 +0000
Message-ID: <427072.c3096163349@nixpkgs.nixlore.dev>
In-Reply-To: <427072@nixpkgs.nixlore.dev>
References: <427072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427072#issuecomment-3096163349
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reporting this! I am surprised that the issue wasn't found earlier as it seems to me that many x86_64-darwin apps would be affected. In any case, a workaround for reqwest / hyper dependent apps is to set:
```toml
# Cargo.toml
[profile.release.package.hyper]
opt-level = 0
```
As pointed out in https://github.com/rust-lang/rust/issues/140686#issuecomment-2974897618.
