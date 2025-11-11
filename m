From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris-free: Can't update games
Date: Tue, 11 Nov 2025 20:00:55 +0000
Message-ID: <446027.c3518552310@nixpkgs.nixlore.dev>
In-Reply-To: <446027@nixpkgs.nixlore.dev>
References: <446027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446027#issuecomment-3518552310
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken a look at this and I can confirm that the vulkaninfo command error is not related to the update issue. From the looks of things, the root cause of the vulkaninfo error is because Lutris tries to manually detect the vulkan driver files (don't know why they are doing this) and then hard-codes the environment of these drivers to the vulkaninfo command. As a result some drivers like the ones for the NVidia GPU's (that I also have), are not properly found by the vulkaninfo command when it's executed by Lutris.

Since we already pack everything into the Lutris FHS, we could just remove the 'fake' environment they created and that should make the application work as expected (worked on my machine):

```
diff --git a/lutris/util/graphics/gpu.py b/lutris/util/graphics/gpu.py
index 26c2f2c87..99050e911 100644
--- a/lutris/util/graphics/gpu.py
+++ b/lutris/util/graphics/gpu.py
@@ -123,9 +123,7 @@ class GPU:
         subprocess_env = dict(os.environ)
         subprocess_env["VK_DRIVER_FILES"] = self.icd_files  # Currently supported
         subprocess_env["VK_ICD_FILENAMES"] = self.icd_files  # Deprecated
-        vulkaninfo_output = system.read_process_output(
-            ["vulkaninfo", "--summary"], env=subprocess_env, error_result=None
-        ).split("\n")
+        vulkaninfo_output = system.read_process_output(["vulkaninfo", "--summary"], error_result=None).split("\n")
         result = {}
         devices_seen = False
         for line in vulkaninfo_output:
```

This type of 'fix' however shouldn't be done downstream (by us) and be fixed directly in Lutris. Preferably, someone should see exactly why they are creating that subprocess environment and if that is really needed, complete it with additional drivers for the NVidia driver cards.

That being said, getting back to the update issue, the Tyrian 2000 looks to have a single update version (the one we've installed), so the 'error' is expected. Am I missing something? Do you have another example where there is indeed an additional update but Lutris doesn't see it?
