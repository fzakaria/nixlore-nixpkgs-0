From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Thu, 07 May 2026 18:31:41 +0000
Message-ID: <515614.c4399997937@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#issuecomment-4399997937
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will check, but wondering if we should just push to the 1.0.0-alpha5? As it includes these new patches?

▰▰▰▰▰
Miles Wirth 🙃

> From: Michal Sojka ***@***.***>
> Sent: 07 May 2026 08:30
> To: NixOS/nixpkgs ***@***.***>
> Cc: Miles Wirht ***@***.***>, Mention ***@***.***>
> Subject: Re: [NixOS/nixpkgs] libfyaml: fixed building issues (PR #515614)

>@wentasah commented on this pull request.
>
>
>
>> @@ -51,6 +51,13 @@ stdenv.mkDerivation (finalAttrs: {
>     patchShebangs test
>   '';
>
>+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
>+    # Autoconf's thread probe can leak the literal "none required" marker
>+    # into libfyaml.pc on Darwin, which then breaks downstream link steps.
>
>It seems this is already reported https://github.com/pantoniou/libfyaml/issues/285. It's fixed on master. From the comments, I'm not sure whether https://github.com/pantoniou/libfyaml/commit/9192deaac095f9881cc1e5756dede683f36b09d6 is the fix or not. @philocalyst Can you verify whether that commit fixes the problem? If yes, it's probably better than the `postInstall` fix.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/515614#discussion_r3202572934
>You are receiving this because you were mentioned.
>
>Message ID: ***@***.***>
