From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.cosmic-autologin: fix flaky test
Date: Thu, 03 Dec 2026 16:16:35 +0000
Message-ID: <597103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597103
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cosmic-autologin` nixos test has been flaky for a while, the most recent one here: https://github.com/NixOS/nixpkgs/pull/597085#issuecomment-7384120517.

logs:
```
16:00:36Z [ERROR] [L:199] The polkit authentication test failed
16:00:36Z [INFO] [L:213] ================================================================================
16:00:36Z [INFO] [L:214] Performing test to launch GUI applications
16:00:36Z [INFO] [L:242] Running: ['cosmic-edit']
16:00:39Z [INFO] [L:279] The GUI application test for 'cosmic-edit' (com.system76.CosmicEdit) passed
16:00:39Z [INFO] [L:242] Running: ['cosmic-files']
16:00:43Z [INFO] [L:279] The GUI application test for 'cosmic-files' (com.system76.CosmicFiles) passed
16:00:43Z [INFO] [L:242] Running: ['cosmic-player']
16:00:48Z [INFO] [L:279] The GUI application test for 'cosmic-player' (com.system76.CosmicPlayer) passed
16:00:48Z [INFO] [L:242] Running: ['cosmic-reader', '/nix/store/hg2qwqk0hab65xdcx4b6lkr4ifj7l6i1-empty-pdf']
16:00:51Z [INFO] [L:279] The GUI application test for 'cosmic-reader' (com.system76.CosmicReader) passed
16:00:51Z [INFO] [L:242] Running: ['cosmic-settings']
16:00:59Z [INFO] [L:279] The GUI application test for 'cosmic-settings' (com.system76.CosmicSettings) passed
16:00:59Z [INFO] [L:242] Running: ['cosmic-store']
16:01:02Z [INFO] [L:279] The GUI application test for 'cosmic-store' (com.system76.CosmicStore) passed
16:01:02Z [INFO] [L:242] Running: ['cosmic-term']
16:01:05Z [INFO] [L:279] The GUI application test for 'cosmic-term' (com.system76.CosmicTerm) passed

[118.53s] cleanup
[118.53s] (finished: cleanup, in 0.00 seconds)
```

It seems to be a `polkit` related timing issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597103
