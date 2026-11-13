From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: opencode
Date: Fri, 13 Nov 2026 07:16:04 +0000
Message-ID: <585600.c6846721959@nixpkgs.nixlore.dev>
In-Reply-To: <585600@nixpkgs.nixlore.dev>
References: <585600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/585600#issuecomment-6846721959
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both hashes are measured now, so this went upstream as #587532 (`opencode: install only the host OS's optional dependencies`).

What `--os=<host>` does to the `node_modules` FOD, on 2.2.6:

| | before (`--os="*"`) | after |
| --- | --- | --- |
| x86_64-linux narSize | 4,460,220,024 B (4.15 GiB) | 2,695,257,416 B (2.51 GiB) |
| aarch64-darwin narSize | 4,460,220,024 B (4.15 GiB) | 2,203,573,800 B (2.05 GiB) |

`--cpu="*"` stays, so the output is still identical across architectures of one OS and the per-OS `outputHash` still covers both. `opencode` and `opencode-desktop` build on both platforms with the narrowed tree (on Darwin the darwin-arm64 `node-pty` prebuilts are still there, so the desktop app is unaffected).

(Disclosure per the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy): this comment was produced with pi 1.5.2, primary model `opencode-go/deepseek-v4.1-flash`; the sizes and builds above were measured on the submitting machines, and the submitter is accountable for them.)
