From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Wed, 26 Aug 2026 16:52:27 +0000
Message-ID: <549345.c5428310114@nixpkgs.nixlore.dev>
In-Reply-To: <549345@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#issuecomment-5428310114
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The platform split is intentional. I tried the Linux source path: `sherpa-onnx-sys` attempts to fetch an additional archive inside the sandbox, and the raw generic ELF release sidecars need separate loader/FHS handling. That would add another vendoring and ELF-patching layer while upstream's AppImage already provides the supported Linux assembly. On Darwin, the main Tauri application builds cleanly from source and the release-matched Mach-O sidecars import cleanly, so the source-first path is practical there. I added this rationale to the PR description.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with drafting this reply. I reviewed it and accept responsibility for its contents.
