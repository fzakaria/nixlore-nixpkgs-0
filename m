From: "xDAN7" <xDAN7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-profiles: init at 1.4.357.0
Date: Sun, 16 Aug 2026 13:04:38 +0000
Message-ID: <553001.c5307574967@nixpkgs.nixlore.dev>
In-Reply-To: <553001@nixpkgs.nixlore.dev>
References: <553001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553001#issuecomment-5307574967
X-GitHub-Login: xDAN7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I went ahead and made a few more changes, so it fits into how the other official Vulkan packages are currently handled:
- downgraded the package from 1.4.360 to 1.4.357 (latest SDK release)
- removed passthru update script, and added vulkan-profiles instead to update.sh inside vulkan-headers, which seems to be used to update these packages in one go
- because I downgraded the package and it hasn't used venv yet, I could remove the postPatch

If you have a different preference, I would be happy to hear about it

---

If you like to build on darwin, I could at least disable the tests:
```diff
-  doCheck = true;                                                                                                                                                                                                                                                                                          
+  doCheck = stdenv.hostPlatform.isLinux;
```
```diff
-  passthru = {                                                                                                                                                                                                                                                                                           
+  passthru = lib.optionalAttrs stdenv.hostPlatform.isLinux { 
```
```diff
-  platforms = lib.platforms.linux;                                                                                                                                                                                                                                                                                   
+  platforms = lib.platforms.unix ++ lib.platforms.windows;
```
