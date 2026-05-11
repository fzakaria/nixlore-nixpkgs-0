From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal: dont strip
Date: Mon, 11 May 2026 17:09:58 +0000
Message-ID: <519076.r4265786542@nixpkgs.nixlore.dev>
In-Reply-To: <519076@nixpkgs.nixlore.dev>
References: <519076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519076#pullrequestreview-4265786542
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR prevents the `tidal` macOS derivation from stripping the upstream `.app` bundle, since stripping invalidates the app’s code signature and can also crash newer `cctools` `llvm-strip` when encountering `_CodeSignature/CodeResources`.

**Changes:**
- Disable the `strip` phase for the `tidal` derivation by setting `dontStrip = true`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
