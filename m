From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra: 12.1.2 -> 12.1.4
Date: Thu, 08 Oct 2026 07:22:01 +0000
Message-ID: <563623.c6054802677@nixpkgs.nixlore.dev>
In-Reply-To: <563623@nixpkgs.nixlore.dev>
References: <563623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563623#issuecomment-6054802677
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more digging, I found this commit https://github.com/NationalSecurityAgency/ghidra/commit/8b4c91d4d5bd1549622bfbade0df199585b98365

It appears like they broke their own timestamps on purpose. I tested a small patch seen below and if fixes most of the issues. However, there are a few more that it doesn't fix.

Patch
```
1 diff --git a/build.gradle b/build.gradle
 2 index 1fe84cac2e..58ebe5b222 100644
 3 --- a/build.gradle
 4 +++ b/build.gradle
 5 @@ -79,7 +79,8 @@ allprojects {
 6   **********************************************************************************/
 7  allprojects {
 8      tasks.withType(AbstractArchiveTask).configureEach {
 9 -        preserveFileTimestamps = true
10 +        preserveFileTimestamps = false
11 +        reproducibleFileOrder = true
12      }
13  }
14  
15 
```
Files still not matching
```
< 01c46fc03e7a8ff9132ea37f8c86133fe44c9f9b3c6eb737e0e3bd1f66a0a6d2  ./lib/ghidra/bom.json
---
> 00e971f313f041132413134a2c537dd130f12bf39064961dd2f7d07e3803e7f7  ./lib/ghidra/bom.json
12c12
< 909b3154712f98db4b622817f11325e4032917442885898e69dd1ac2ce0ee27d  ./lib/ghidra/docs/GhidraAPI_javadoc.zip
---
> a5a7deeaa21b8c622623a0a236c9334d74cf1013e1a8d199756e2357925a63d9  ./lib/ghidra/docs/GhidraAPI_javadoc.zip
3532c3532
< 7b52da9b4d5b76d647b030a82da6690e2d28cd035aaf56cc03d054fd76f4faa7  ./lib/ghidra/Ghidra/Features/PyGhidra/pypkg/dist/pyghidra-3.1.0.tar.gz
---
> 0aa51324fd9b48ce9525c5cbe2ed3f916fb0c2dc7444a7f5ee80bf0827dfe3f9  ./lib/ghidra/Ghidra/Features/PyGhidra/pypkg/dist/pyghidra-3.1.0.tar.gz
3756,3757c3756,3757
< 45bbb1b568337080774b385ad6906edbecc716e2e49d9e3a99de90c4bfd34eaf  ./lib/ghidra/Ghidra/Framework/SoftwareModeling/lib/SoftwareModeling.jar
< fc7e0bb72494369f5e089b50da645649bf6c469bf3faa8f6df87f187b0c98e18  ./lib/ghidra/Ghidra/Framework/SoftwareModeling/lib/SoftwareModeling-src.zip
---
> ab700b512a1ca0d37ac1ec8cb0449bdd42142ce7422792b0e72e459bcf70f665  ./lib/ghidra/Ghidra/Framework/SoftwareModeling/lib/SoftwareModeling.jar
> 80f61c7ea953b3536ff380099bfbeef16ca54256e053d381acae91e64c8ab635  ./lib/ghidra/Ghidra/Framework/SoftwareModeling/lib/SoftwareModeling-src.zip
```
