From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlivePackages: add meta.sourceProvenance to packages with JAR files
Date: Sun, 17 May 2026 11:32:43 +0000
Message-ID: <516221.c4470473762@nixpkgs.nixlore.dev>
In-Reply-To: <516221@nixpkgs.nixlore.dev>
References: <516221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516221#issuecomment-4470473762
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three updates, mostly prompted by further experiments in rebuilding the .jar files:
- removed some false positives from `scriptExts`
- introduced `hasJar` to flag existence of bytecode anywhere in the container (not just in the 'scripts' folder): this makes it easy to override `hasJar = false` without breaking the existing mechanism for adding Java as a build input
- resolve the conflict with the latest `mainProgram` addition on master
