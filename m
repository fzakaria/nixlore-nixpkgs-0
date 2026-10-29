From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] linuxPackages: add kernelModuleInstallHook, apply hook to appropriate packages
Date: Thu, 29 Oct 2026 13:50:07 +0000
Message-ID: <578004.c6498482457@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004#issuecomment-6498482457
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Rebase fixes**
- `gcadapter-oc-kmod`: reconciled upstream's new `installTargets`-based signing conversion with the hook version.
- `yt6801`: dropped the commit; upstream already passes `kernelModuleMakeFlags`, so the remaining change was unnecessary.
- `lttng-modules`: added `kernelModuleDirs = [ "src" ]`.
- `tp_smapi`: preserved upstream's `hdapsd.ko` rename by renaming `hdaps.ko` and updating `modules.order` in `preInstall`. The module is now signed under its final name, so the certificate has `CN=hdapsd.ko`.
- `openafs`: resolved `src/libafs/MODLOAD-*-MP`/`-SP` at build time instead of hardcoding `-MP`; the hook fails if no directory matches.
- All package commit subjects now use the `linuxPackages.<attr>:` prefix (`vmware-modules` → `linuxPackages.vmware`, `linux-gpib-kernel` → `linuxPackages.linux-gpib`).
