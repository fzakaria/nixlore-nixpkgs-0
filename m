From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] linuxPackages: add kernelModuleInstallHook, apply hook to appropriate packages
Date: Sat, 24 Oct 2026 12:39:13 +0000
Message-ID: <578004.c6384315347@nixpkgs.nixlore.dev>
In-Reply-To: <578004@nixpkgs.nixlore.dev>
References: <578004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578004#issuecomment-6384315347
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Similar PR: #577224

Interesting, I din't notice it before creating this one. But on the other hand, it didn't exist, when I started working on this branch.

Similar handling for the module installs, but also handles module build.

I skipped the module build part, because this is usually handled really well by the module buildsystems itself. Only the install step seemed worth fixing, since it now needs to handle the `kmodigest` part properly and also involves some common boilerplate to remove.

This hook intentionally separates the `installKernelModulesPhase` flags from the regular `(make|install)Flags`, so they don't interfere. The `modules_install` target has a very limited set of flags, which in all the touched packages don't need to be altered by the package derivation. If this changes or is desired, a separate flags array could be added to customize them.



> For what it's worth: This fixed my build issues for vmware. Where I originally had the error:

Yes, that is expected. Many of the packages touched in this PR have the same problem. 

This branch started as a "fix all certificate errors" task, but after seeing the same change applied to each package, I abstracted those steps away in a hook.
