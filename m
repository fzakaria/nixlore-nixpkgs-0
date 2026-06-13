From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] authentik: add updateScript
Date: Sat, 13 Jun 2026 01:45:24 +0000
Message-ID: <492436.r4489909492@nixpkgs.nixlore.dev>
In-Reply-To: <492436@nixpkgs.nixlore.dev>
References: <492436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492436#pullrequestreview-4489909492
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing that sticks out is that when running the script against 2025.12.5/3.2025.12.4 (i.e. the one that's currently on *master* and causing the merge conflict), it yields different hashes for *websiteHashes.

hash mismatch details
Comparing b555e11d5a05450d8adc2976286ceed2bd9da61c (the commit this PR is based on) to d101b70937dfb90f3b55c9b22c77d8b34fade642 (current *master*) has this diff:
```diff
     outputHash =
       {
-        "aarch64-linux" = "sha256-GL5FPIBnoEXYtw8DPJpRPe3tT3qioN4AdoeOmCoiYsM=";
-        "x86_64-linux" = "sha256-AnceTipq6uUvTbOAZanVshAbAJ9LS1kwImbttTOcWxc=";
+        "aarch64-linux" = "sha256-smm9x29z7gOI7Wq0NvP45KHtBbT6p1lH6IjEf9LRuGs=";
+        "x86_64-linux" = "sha256-K86wnn50svP+QG3i0mggH8RQgfoIqEmyQTouz35xzw8=";
       }
       .${stdenvNoCC.hostPlatform.system} or (throw "authentik-website-deps: unsupported host platform");
```
Running this script with `-a 2025.12.5 -c 3.2025.12.4` however yields:
```patch
   "websiteHashes": {
-    "aarch64-linux": "sha256-GL5FPIBnoEXYtw8DPJpRPe3tT3qioN4AdoeOmCoiYsM=",
-    "x86_64-linux": "sha256-AnceTipq6uUvTbOAZanVshAbAJ9LS1kwImbttTOcWxc="
+    "aarch64-linux": "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=",
+    "x86_64-linux": "sha256-yDjwN/+lX2i9WYDXq4yWwf9o8nA4342iHDDQH4Jt7eQ="
   },
```
The *webuiHashes* however match.
Also ignore the *fakeHash* for *aarch64*, I don't have a connected builder handy.

I'm not sure why this happens, but I think it's worth interrogating before merging.

Other than that I've left a few comments, and tried very hard to keep my nits to a minimum.
I write a lot of shell code, and I solve a lot of problems using shell code that really shouldn't be shell code.
However in this case I really think that this update script *shouldn't* be shell code.
Using *coproc* does have 4 uses in *nixpkgs* (at time of writing) and none of them have even a fraction of the complexity of this one.
Basically all uses of *jq* on the other hand boil down to field accesses or constructing the resulting JSON.
Both the subprocesses as well as the parsing/constructing and actual handling of the data structure are available in Python (to name just one example[^python]) with *much* better error handling.
Like, *I* can read coproc calls and dynamic filedescriptor assignments for indirection without cracking open a man-page, but I don't think many people can.

[^python]: Believe it or not, I *hate* Python, but I still think it'd be a better fit.

Anyway, none of that is a blocker IMHO.
The update script generates usable hashes, the nix code builds, and the changes allow overriding the source (for instance to add patches).
Please note that my review of this PR was not exhaustive.
