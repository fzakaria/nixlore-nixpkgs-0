From: "HarisDotParis" <HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ansible-core: 2.18.7 -> 2.19.0
Date: Fri, 01 Aug 2025 21:23:44 +0000
Message-ID: <428656.r3080601177@nixpkgs.nixlore.dev>
In-Reply-To: <428656@nixpkgs.nixlore.dev>
References: <428656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428656#pullrequestreview-3080601177
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Python 3.11 isn't supported anymore, so line 38 (`disabled = pythonOlder "3.xx"`) has to be updated from 3.11 to 3.12.

Source: https://github.com/ansible/ansible/blob/f2612fbe3ae3c9d5aafab612ee3f04dc2eb24378/changelogs/fragments/python-support.yml

Also, this is no minor release, so this PR mustn't be backported. Not only has the controller (the host running Ansible) no support for Python 3.11 anymore, but Python 3.8 on the target (the host being deployed to) isn't supported as well.
