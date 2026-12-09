From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab: broken and painful upgrades, gitlab has to be made available as multiple versioned packages?
Date: Wed, 09 Dec 2026 12:29:21 +0000
Message-ID: <599697.c7551014209@nixpkgs.nixlore.dev>
In-Reply-To: <599697@nixpkgs.nixlore.dev>
References: <599697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/599697#issuecomment-7551014209
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GitLab maintenance is already quite hard, because of many packages involved. Here some notes regarding the things you've mentioned.

"The database was created using collation version": This is a normal thing when you upgrade your postgresql version. In the error message is a SQL command that you should run after a postgresql update to fix it

I don't want to provide a versioned GitLab. This will become soon extremly awful to maintain. We want to provide the latest GitLab version on all supported NixOS versions. I personally host multiple GitLab instances and we never have problems with the upgrade path. I expect you to update the VM Nixpkgs version often enough so that the update path work. This means here that you need to update your VM more often than every 3 months.
I see this as a non-issue, you have much more problems when you have your VM not up-to-date (and every few weeks would even be enough here!).

Personally, I'd only do the construct of versioned GitLab if I get paid for that, I won't do this for free. Note: I would do versioned GitLab when GitLab releases a new major version during one of our NixOS release cycles.

(btw this is also in line with Nixpkgs guidelines for versioned packages. We don't want to offer them if we can prevent it)
