From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `readOnlyPkgs` Fails Due to lib.mkIf Definition in `hardware/facter/system.nix`
Date: Thu, 23 Oct 2025 12:52:28 +0000
Message-ID: <454884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454884
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

facter does not work in the condition where you are using the readOnlyPkgs nixosModule (part of nixpkgs). I can't rebuild my system unless I  add ` disabledModules = [ "hardware/facter/system.nix" ];` to my configuration. Some check needs to be made to not override hostPlatform when using that module.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454884
