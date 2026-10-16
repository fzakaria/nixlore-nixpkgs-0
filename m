From: "MegaManSec" <MegaManSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gixy: 0.1.21 -> 0.13.0; RFC: switch to maintained fork
Date: Fri, 16 Oct 2026 00:33:58 +0000
Message-ID: <471466.c6205269380@nixpkgs.nixlore.dev>
In-Reply-To: <471466@nixpkgs.nixlore.dev>
References: <471466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471466#issuecomment-6205269380
X-GitHub-Login: MegaManSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the `proxy_set_header_redefinition` hit on `Connection ""`, it turns out that whether it matters depends on the nginx version. Since ~1.29.7 (nginx/nginx@6bb27a6), nginx no longer sends `Connection` upstream by default, so on master/26.05 (nginx 1.30.6/1.31.7) dropping it changes nothing. So that _is_ a Gixy false positive. But on older nginx, such as 25.11's `nginxStable` (1.28.3), those `proxyPass` locations fall back to `Connection: close` and lose upstream keepalive. If that actually matters for a backport, adding `proxy_set_header Connection "";` to `recommendedProxyConfig` fixes it, and I guess it's safe next to `proxyWebsockets` because nginx skips the empty value. I'm not sure yet what to do about that (I have a PR, but unsure how to properly handle this now that there are older versions and newer version discrpencies, and Gixy is supposed to be version-agnostic)

Also I thought of a creative way to fix the `return 403`/`404` thing from `return_bypasses_allow_deny` (see MegaManSec/Gixy-Next#112).

Also note we have`gixy --skips <plugin,...>` if we need it, jfyi.
