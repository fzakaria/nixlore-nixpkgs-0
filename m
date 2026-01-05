From: "vypxl" <vypxl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security.pam: Update in gcp pam_oslogin_login rejects normal user logins
Date: Mon, 05 Jan 2026 14:48:22 +0000
Message-ID: <476160.c3710741624@nixpkgs.nixlore.dev>
In-Reply-To: <476160@nixpkgs.nixlore.dev>
References: <476160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476160#issuecomment-3710741624
X-GitHub-Login: vypxl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this commit: https://github.com/GoogleCloudPlatform/guest-oslogin/commit/3f2e3713657d9ca9fd9491cfc5b2d92a239fe3a8, which re-introduces the account functionality after it was removed in https://github.com/GoogleCloudPlatform/guest-oslogin/commit/1aebe41f9265a4bac913a40a00a681036bb3df11. A comment on the new account impl reads:
 
```c
// pm_sm_acct_mgmt is the account management PAM implementation for non-admin users (or users
// without the proper loginAdmin policy). This account management module is intended for custom
// configuration handling only, where users need a way to in their stack configurations to
// differentiate a OS Login user. The Google Guest Agent will not manage the lifecycle of
// this module, it will not add this to the stack as part of the standard/default configuration
// set.
```

They seem to have changed the way the pam module is used. The info in the readme is outdated. It states that the module checks if the user is a gcp user, and if not, returns ignore. However, in the new code, the account functionality tries to authorize the user as a gcp user, fails, and returns failure instead of ignoring.

At least this is what I got from reading the code. These changes were introduced in September 2023, and the nix package was previously using a version from August 2023, before being updated here: https://github.com/NixOS/nixpkgs/commit/1d4e4fe41f9256aab5b81e84f00b43745150ff14.

Maybe this module is simply not required anymore, but this needs more investigation.
