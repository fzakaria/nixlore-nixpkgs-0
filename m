From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ship correct NFS modules when mounting from initrd
Date: Tue, 03 Mar 2026 21:14:25 +0000
Message-ID: <492102.r3884916751@nixpkgs.nixlore.dev>
In-Reply-To: <492102@nixpkgs.nixlore.dev>
References: <492102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492102#pullrequestreview-3884916751
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure that this is the way to solve the issue.
1. Yes, one can use `nfs4` as a filesystem type to indicate that I want to mount nfs4,
    but I can also use `nfsvers=4` as a mount option, which is the recommended way.
    In the latter case, this method would quietly fail. 
2. There should  also be a test that covers the specific case of mounting nfs in the initrd
    phase.

I am not super familiar with the details and caveats of the initrd. It would be good if someone else could look at this PR.
