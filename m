From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab: broken and painful upgrades, gitlab has to be made available as multiple versioned packages?
Date: Thu, 10 Dec 2026 20:49:35 +0000
Message-ID: <599697.c7600017562@nixpkgs.nixlore.dev>
In-Reply-To: <599697@nixpkgs.nixlore.dev>
References: <599697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599697#issuecomment-7600017562
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't offer the full migration path for every user of every GitLab version, that's correct. I (and I think also the rest of the team) expect users of the GitLab module to update their Nixpkgs often enough that this is just a non-issue. When they don't do that they have much more problems, especially with a vulnerability-prone software like GitLab.

 I don't see the benefit of providing every version necessary for all migration paths. It would surely be 4-5x the effort of the current packaging while it would only help few (to very few) people. We'd also need to mark these versions insecure very soon (i.e. three months after existence), which is not really what we aim for.

For the record, here is the guideline I mentioned (you could probably argue about that in both ways)

> Because every version of a package in Nixpkgs creates a potential maintenance burden, old versions of a package should not be kept unless there is a good reason to do so. For instance, Nixpkgs contains several versions of GCC because other packages don’t build with the latest version of GCC. Other examples are having both the latest stable and latest pre-release version of a package, or to keep several major releases of an application that differ significantly in functionality.
> \- https://github.com/NixOS/nixpkgs/tree/master/pkgs
