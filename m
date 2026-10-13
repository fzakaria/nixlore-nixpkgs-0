From: "ndgigliotti" <ndgigliotti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Tracking:_End=E2=80=90to=E2=80=90end_NixOS_boot_security?=
Date: Tue, 13 Oct 2026 03:29:36 +0000
Message-ID: <549372.c6137555257@nixpkgs.nixlore.dev>
In-Reply-To: <549372@nixpkgs.nixlore.dev>
References: <549372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549372#issuecomment-6137555257
X-GitHub-Login: ndgigliotti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @emilazy and @ElvishJerricco, I wanted to check how this fits with your work before opening any PRs.

I had trouble getting Secure Boot working on my Surface Laptop Studio 2. Limine went to a black screen without ever showing its menu. Lanzaboote boots fine from a USB stick, but hangs on a black screen right after the systemd-boot menu when booting from the internal SSD. A plain systemd-stub UKI boots fine from the same disk.

I built a UKI installer into the stock systemd-boot module with a lot of help from Codex and Claude Code. It builds one UKI per generation with systemd-stub and ukify, and can sign them with a db key kept on the machine. I reviewed the code and run it daily. It's been my laptop's only boot path for a couple of weeks, with Secure Boot on and a TPM-unlocked LUKS root, through systemd updates and rollbacks. I also had help writing this comment, which I reviewed too.

The working branch includes NixOS VM tests: https://github.com/NixOS/nixpkgs/compare/master...ndgigliotti:nixpkgs:systemd-boot-uki-signed-managers

I could submit it in four parts:

1. Unsigned UKIs
2. Signing UKIs
3. Keeping old generations' images across systemd updates
4. Signing systemd-boot itself

Install-time signing conflicts with your build-time approach, so I don't want to push 2 and 4 as a competing design. Would 1 and 3 be useful, or do your plans already cover UKIs? If nothing fits, I'll keep it out of tree and switch to yours when it lands.
