From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/continuwuity: remove user & group options
Date: Tue, 01 Dec 2026 11:10:06 +0000
Message-ID: <591420.r6130056194@nixpkgs.nixlore.dev>
In-Reply-To: <591420@nixpkgs.nixlore.dev>
References: <591420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591420#pullrequestreview-6130056194
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc we want a static user, otherwise we have to take the performance penalty of chown-ing the database every time the unit is started

Also, `User`/`Group` are still used even if they exist, and `DynamicUser` implicitly enables other options too.
See `systemd.exec(5)`:
> [...] **The user and group name to use may be configured via User= and Group= (see above).** If these options are not used and dynamic user/group allocation is enabled for a unit, the name of the dynamic  user/group  is implicitly derived from the unit name. If the unit name without the type suffix qualifies as valid user name it is used directly,  otherwise  a  name incorporating  a  hash  of it is used. **If a statically allocated user or group of the configured name already exists, it is used and no dynamic  user/group  is  allocated.** [...]

Requesting changes just to make sure this doesn't get merged accidentally, but feel free to dismiss if what I said was wrong 😅
