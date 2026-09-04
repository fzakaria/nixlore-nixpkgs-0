From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buzz-desktop: init at 0.5.22
Date: Fri, 04 Sep 2026 19:15:50 +0000
Message-ID: <549345.c5545359025@nixpkgs.nixlore.dev>
In-Reply-To: <549345@nixpkgs.nixlore.dev>
References: <549345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549345#issuecomment-5545359025
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this PR from Buzz Desktop 0.5.20 to the current 0.5.22 release and
rebased it onto Nixpkgs master as one commit.

The update refreshes the source, AppImage, sidecar, Cargo, and pnpm hashes. The
sidecar-discovery patch is rebased to the 0.5.22 source. Two packaging fixes are
included:

- `perl` is now an explicit Darwin test dependency. Upstream added an
  escaped-descendant process-group test whose helper invokes Perl; the test
  failed when Perl was absent from `PATH` and passes unchanged once the test
  dependency is declared. No test is skipped.
- `libayatana-appindicator` is now in the Linux FHS closure for the AppImage's
  tray integration.

Fresh validation passed on both claimed platforms. On x86_64-linux,
`nixpkgs-vet` passed, `nixpkgs-review` built `buzz-desktop`, and the result was
launched successfully in the active x395 Hyprland session. On aarch64-darwin,
the full source build and install checks passed: 3164 Rust unit tests, 7 CSP
tests, and 3 audio-mixer tests passed with zero failures. The signature,
entitlements, deployment target, updater absence, and bundled CLI smoke were
also rechecked.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) materially assisted with
the package changes, validation, commit preparation, and this comment. I
reviewed the complete final diff, evidence, PR text, and this comment, and I
accept responsibility for their correctness, licensing, and published text.
