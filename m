From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.26.1 -> 10.28.0
Date: Sat, 10 Jan 2026 10:37:55 +0000
Message-ID: <473587.c3732374062@nixpkgs.nixlore.dev>
In-Reply-To: <473587@nixpkgs.nixlore.dev>
References: <473587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473587#issuecomment-3732374062
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's this change, how did I not notice it: https://github.com/pnpm/pnpm/releases/tag/v10.27.0

> Projects using the store are now registered via symlinks in {storeDir}/v10/projects/. This enables pnpm store prune to track which packages are still in use by active projects and safely remove unused packages from the global virtual store.

> Semi-breaking. Changed the location of unscoped packages in the virtual global store. They will now be stored under a directory named @ to maintain a uniform 4-level directory depth.

```console
--- result-old
+++ result-new
├── stat {}
│ @@ -1,7 +1,7 @@
│  
│    Size: 68           Blocks: 0          IO Block: 4096   symbolic link
│  Device: 254,1        Access: (0777/lrwxrwxrwx)  Uid: ( 1000/     gep)   Gid: (  100/   users)
│  
│ -Modify: 2026-01-10 10:34:46.884066493 +0000
│ +Modify: 2026-01-10 10:36:29.962080400 +0000
│   --- result-old/v10
├── +++ result-new/v10
│ ├── file list
│ │ @@ -1,2 +1,3 @@
│ │  files
│ │ +index
│ │ +projects
│ │ -index
```

Let's just delete `projects` if it exists.
