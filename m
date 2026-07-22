From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] flameshot: toctou symlink attack fix (CVE-2026-62294)
Date: Wed, 22 Jul 2026 22:44:31 +0000
Message-ID: <544600.c5052373417@nixpkgs.nixlore.dev>
In-Reply-To: <544600@nixpkgs.nixlore.dev>
References: <544600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544600#issuecomment-5052373417
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am really confused about this "vulnerability". I think it might not have been properly patched upstream, or I didn't understand it at all.
> 
> I have tried the following:
> 
> ```shell
> ln -s $HOME/testingflameshot /tmp/2026-07-22_21-03.png # change to current date
> ```
> 
> where `$HOME/testingflameshot` does not exist
> 
> Then I ran
> 
> ```shell
> flameshot screen -n 0 --path /tmp
> ```
> 
> And watched the `$HOME/testingflameshot` file being created.
> 
> I tried unpatched 13.3.0, patched 13.3.0, and 14.0.0, all did this behaviour.
> 
> Anyway, this PR seems to patch it properly (as far as upstream is concerned), I just might not be grasping the vulnerability details.

You'd need to test it with more than one local user essentially:
The vulnerability specifically targets "Open With..." because that route would always put files in `/tmp`, accessible to all local users. This feature is used in GUI editor mode, where users can press Ctrl+O to open a screenshot in another application. 
Following predictable naming convention, one user could create a symlink in `/tmp` targeting a specific name. That symlink would point to another user's personal file. As far as I understand, that's supposed to happen right after a screenshot file with that exact filename is created by the victim. Then, on saving the image, it would use victim's permissions and overwrite their original file by following that link (say, someone's ssh config).

(Edited; re-reading the original vulnerability note to explain it made me more confused honestly)
