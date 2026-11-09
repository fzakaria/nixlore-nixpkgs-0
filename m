From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fresh-editor: add missing oniguruma to fix build
Date: Mon, 09 Nov 2026 14:15:46 +0000
Message-ID: <585026.c6742243471@nixpkgs.nixlore.dev>
In-Reply-To: <585026@nixpkgs.nixlore.dev>
References: <585026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585026#issuecomment-6742243471
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not reproduce the error, so I can only guess that the self-updater test may be flaky. Upstream released version [0.5.8](https://github.com/sinelaw/fresh/releases/tag/v0.5.8) three days ago. If the test fails whenever a new version appears, that failure is expected and reproducible.

Apart from this issue, upstream provides a self-update feature, so I think we can omit it.

https://github.com/NixOS/nixpkgs/blob/5d6d3cba7640792e8d82e87109fa8d6806af3de6/doc/languages-frameworks/rust.section.md?plain=1#L224-L227

In addition, compared to [0.5.4](https://github.com/sinelaw/fresh/blob/v0.5.4/crates/fresh-editor/Cargo.toml#L75), the feature list in the [latest](https://github.com/sinelaw/fresh/blob/81e1ff435a428439492a4e52bac0a31634021963/crates/fresh-editor/Cargo.toml#L75) upstream has changed. However, making it opt-in will likely prevent maintainers from using the nixpkgs-update bot more often. Is this approach okay with you?
