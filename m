From: "saccles" <saccles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: Feature Request - Implementing security by default
Date: Fri, 19 Jun 2026 16:30:23 +0000
Message-ID: <533344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533344
X-GitHub-Login: saccles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TLDR: modify the default configuration in nix itself or in the configuration.nix file to maximize security and require users to change these settings if needed and explicitly be informed that this may lead to a security trade off.

I just wanted to quickly suggest a potential feature for the future, which is to enable security by default in NixOS, namely through the configuration.nix config file. While certainly not a very important feature, it may nevertheless be beneficial. I could also submit a pull request, but I'd need first learn more about NixOS and its OS and kernel hardening features and also would need to confirm with the development team that this is in fact a useful feature; I would prefer not to spend my time making this changes for them to be rejected by the development team.

One example of a potentially insecure default option: 
According to https://nixos.org/manual/nixos/stable/options#opt-boot.loader.systemd-boot.editor, the boot.loader.systemd-boot.editor field is automatically enabled (for backwards compatibility) but also presents a security risk as it allows privilege escalation to root via kernel parameters. For security purposes, it may make sense to either change the default configuration to false in the configuration system or to add a line to the default configuration.nix file that sets the field to false. One could then add a note to the installation manual that says to explicitly enable the field if facing backwards compatibility issues. Other examples may also exist.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/533344
