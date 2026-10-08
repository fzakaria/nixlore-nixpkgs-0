From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers of NixOS tests cannot ssh into another container
Date: Thu, 08 Oct 2026 18:47:08 +0000
Message-ID: <571668.c6066752684@nixpkgs.nixlore.dev>
In-Reply-To: <571668@nixpkgs.nixlore.dev>
References: <571668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571668#issuecomment-6066752684
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a fan of disabling `SSHCONF_CHECKPERM` in Nixpkgs.  But if we go this way, at least we should keep the `st_mode` check and just skip the `st_uid` check.  Disabling `SSHCONF_CHECKPERM` only in NixOS tests seem fine.

Also not a fan of modifying ssh to "fix" this issue.  I think there are more programs having similar issues and ssh is just one of them.  Fixing the file owner/group is the right thing to me.  Can we map root inside the container to the same root outside the container and use a non-root user to do things in the container?

(Not an expert of container or NixOS test driver, so please take my words with a grain of salt.)
