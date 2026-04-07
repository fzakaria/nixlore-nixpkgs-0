From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upstream SELinux support plan for Nix installer and runtime
Date: Tue, 07 Apr 2026 07:00:08 +0000
Message-ID: <507501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507501
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello NixOS Contributors👋

The legacy Nix shell installer intentionally aborts on enforcing SELinux systems, while the experimental installer path already claims SELinux support. I want to help upstream and harden SELinux support end-to-end.

My scope:
- verify installer behavior on Fedora/RHEL-family systems with SELinux enforcing
- document expected labels and policy requirements for /nix and daemon-related paths
- add regression tests for daemon startup and post-install store/profile labeling
- identify follow-up runtime gaps where contexts are not preserved after store/profile mutations
- audit critical nixpkgs packages currently built with SELinux support disabled

initial deliverables:
1. CI/test matrix for SELinux-enabled distros
2. documented file-context strategy for /nix
3. follow-up PRs for installer labeling/policy integration
4. runtime investigation for restorecon or libselinux integration

---
GitHub: https://github.com/NixOS/nixpkgs/issues/507501
