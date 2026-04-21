From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] switch-to-configuration-ng: restart changed user units on switch
Date: Tue, 21 Apr 2026 12:22:26 +0000
Message-ID: <507588.rc3117362906@nixpkgs.nixlore.dev>
In-Reply-To: <507588.patch.5cc82c4922f8@nixpkgs.nixlore.dev>
References: <507588@nixpkgs.nixlore.dev> <507588.patch.5cc82c4922f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507588#discussion_r3117362906
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs

Shouldn't we track failed user jobs above and return an error if any failed, like we do for jobs in the system scope?

Or is it a conscious decision to not do that? If so, a comment might be useful as it's a noticeable difference from the user scope.

With the current implementation, a user wouldn't be able to know whether the (user scope) switch was successful without parsing the logs, no?

(If changed, the test could include a failing unit in the user scope as well)
