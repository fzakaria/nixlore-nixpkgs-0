From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: Rust Tarmageddon (CVE-2025-62518)
Date: Mon, 27 Oct 2025 19:55:20 +0000
Message-ID: <455265.c3453062208@nixpkgs.nixlore.dev>
In-Reply-To: <455265@nixpkgs.nixlore.dev>
References: <455265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455265#issuecomment-3453062208
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify this vulnerability, it's just that the rust library may parse a tar file differently and extract different contents than other libraries/programs. That can be dangerous e.g. if you review a python library .tar and it looks fine, but uv parses it differently and extracts malicious files you didn't see in your review, but for a program like ripgrep-all it's not like running the tool against a malicious .tar would result in code execution. It just might find different results in the tarball than extracting it with other programs would.
