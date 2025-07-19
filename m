From: "ndrwstn" <ndrwstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Calamares Installer: Fails on hardware with insecure packages (e.g., Broadcom on Macs)
Date: Sat, 19 Jul 2025 21:31:54 +0000
Message-ID: <426765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426765
X-GitHub-Login: ndrwstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The NixOS graphical installer (Calamares) fails to install on certain hardware, notably older Mac, that requires drivers (e.g. "broadcom-sta-6.30...") flagged as insecure in nixpkgs. The installer correctly identifies the hardware and adds the necessary driver to the generated configuration, but because the driver is marked as insecure, the installation process halts with an error.

There is currently no UI option in the installer to permit insecure packages, analogous to the existing "Allow non-free software" checkbox. 


**Steps To Reproduce**

1.  Boot the NixOS 25.05 graphical installer on a machine that requires a driver marked as insecure. A common example is an older MacBook that requires the `broadcom-sta` package for Wi-Fi.
2.  Proceed through the installation steps (language, keyboard, location).
3.  Ensure "Allow non-free software" is checked, as this is often required for the same hardware.
4.  When you reach the final summary screen and click "Install," the process will fail during the Nix configuration evaluation.

**Expected behavior**
There are two possible ideal outcomes:

1.  **Preferred Solution:** The installer UI should provide a checkbox, "Allow insecure packages," similar to the existing one for non-free software. Selecting this would add the necessary packages detected by the hardware scan to the `nixpkgs.config.permittedInsecurePackages` list in the generated `configuration.nix`.
2.  **Alternative Solution:** The installer could allow the installation to proceed even if an insecure hardware driver is detected but not strictly necessary for installation (e.g., a Wi-Fi driver when connected via Ethernet). It could warn the user that certain hardware will not work without manual configuration post-install.

**Additional context**
This issue effectively makes the graphical installer unusable for a significant class of hardware. While the manual installation provides a workaround, it presents a steep learning curve and a frustrating initial experience for users who would otherwise be well-served by the graphical installer.  In fact, I suspect many will be entirely unsuccessful--as I basically was.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/426765
