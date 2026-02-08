From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] selinuxPackages: init; selinux (all): 3.8.1 -> 3.10; selinux-refpolicy: 2.20250213 -> 2.20250923; selinux-sandbox: 3.3 -> 3.10
Date: Sun, 08 Feb 2026 07:59:22 +0000
Message-ID: <485821.r3769173076@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821#pullrequestreview-3769173076
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR looks great, I've kicked off a large set of builds for native and cross.

One nice thing with this PR, is the update includes https://github.com/SELinuxProject/selinux/commit/04a592bf2fc5f7ef681ae04cc56bef20cca377d0. This is necessary so we could build the policy inside of a derivation since we get this error:
```
libsemanage.semanage_pipe_data: Child process /usr/libexec/selinux/hll/pp failed with code: 1. (No such file or directory).
libsemanage.semanage_compile_module: abrt: libsemanage.semanage_pipe_data: Unable to execute /usr/libexec/selinux/hll/pp. (No such file or directory).
. (No such file or directory).
libsemanage.semanage_direct_commit: Failed to compile hll files into cil files. (No such file or directory).
semodule:  Failed!
```

This likely means we can continue #396177 after this PR merges.
