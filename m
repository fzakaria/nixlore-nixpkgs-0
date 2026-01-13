From: "auroraveon" <auroraveon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup: updating system rustup causes toolchains in ~./.rustup/toolschain to point to the old rustup
Date: Tue, 13 Jan 2026 03:17:21 +0000
Message-ID: <473661.c3741646704@nixpkgs.nixlore.dev>
In-Reply-To: <473661@nixpkgs.nixlore.dev>
References: <473661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473661#issuecomment-3741646704
X-GitHub-Login: auroraveon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah i can confirm that reinstalling the toolchain does fix it:

```
rustup toolchain uninstall stable
rustup toolchain install stable
```

edit: this immediately seems to confuse rust-analyzer or whatever:

```
> rust-analyzer
error: Unknown binary 'rust-analyzer' in official toolchain 'stable-x86_64-unknown-linux-gnu'.
```

although i might be stupid and forgot this is a required step:
```
rustup component add rust-analyzer
```
