From: "u3kkasha" <u3kkasha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] antigravity-cli: init at 1.0.2
Date: Sat, 23 May 2026 05:21:58 +0000
Message-ID: <523246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523246
X-GitHub-Login: u3kkasha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there! 👋

I joined the amazing NixOS community about a month ago, and as a novice, this is one of my very first packaging contributions. I'm incredibly excited to learn, grow, and contribute more to this ecosystem!

To help me navigate the guidelines and strict folder structures of this vast repository, I prepared this Pull Request with the guidance of my AI pair programmer. We’ve done our absolute best to adhere strictly to the standards in `CONTRIBUTING.md`—including utilizing the new `pkgs/by-name` structure, adding a dedicated maintainer entry in a separate commit first, and cleaning up recursive sets in the Nix expression.

### 🚀 Context & Migration Urgency
Google recently launched the **Antigravity CLI** (`agy`), which is the official, Go-based successor to the older Node-based **Gemini CLI**.
* **Upcoming Migration Deadline**: Gemini CLI will officially stop serving requests on **June 18, 2026**. Users are required to migrate before this date.
* **Go vs Node**: Rewritten from the ground up in Go, the new CLI is extremely snappy, has a much smaller footprint, and includes a full Terminal User Interface (TUI) with support for multi-step reasoning and dynamic tool-calling.
* **Timely Addition**: Having `antigravity-cli` packaged and available natively in Nixpkgs will be incredibly helpful to all Nix developers transitioning before the June 18 cutoff.

### What this PR does:
- Adds the `antigravity-cli` package (Google's Go-based terminal user interface agent client) at version `1.0.1`.
- Declares `u3kkasha` as the package maintainer.
- Uses `autoPatchelfHook` to dynamically link the pre-compiled binary on Linux systems.

### Verification:
- Checked maintainers list with `nix-build lib/tests/maintainers.nix` (succeeded cleanly).
- Built locally using `NIXPKGS_ALLOW_UNFREE=1 nix-build -A antigravity-cli` (built successfully).
- Manually executed `./result/bin/agy --help` on Linux x86_64 to verify the dynamic linking works and the binary starts up correctly.

Since I am still learning, I would genuinely appreciate any constructive feedback, code reviews, or suggestions on how I can improve this packaging work. Thank you so much for your time and guidance!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/523246
base-commit: 9dd9cfb2392862f99b5374a42784cc8b2a2f4665
