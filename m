From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: use certifi for the CA bundle
Date: Mon, 30 Nov 2026 15:04:53 +0000
Message-ID: <592216.c7282398330@nixpkgs.nixlore.dev>
In-Reply-To: <592216@nixpkgs.nixlore.dev>
References: <592216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592216#issuecomment-7282398330
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM on adding certifi to dependencies, that's cleaner than patching each package.

However, we have a bug in the certifi patch with the system CA bundle: it ignores `/etc/ssl/certs/ca-certificates.crt`, which is where NixOS puts the CAs from `security.pki`. As a result, awscli2 no longer trusts custom CAs added there. 

On master this works because the current `system-ca-bundle.py` patch reads that file, but removing it breaks this case.

#589174 fixes this properly by making certifi fall back to `/etc/ssl/certs/ca-certificates.crt`. Maybe we should keep the current `system-ca-bundle.py` patch until #589174 is merged (option O1), or merge this PR but accept this regression (option O2). What do you think?

I think O2 is acceptable since botocore and every other certifi-based package already behave this way, and #589174 will fix them all at once (though it might take a few months). In the meantime, affected users can workaround it by setting `NIX_SSL_CERT_FILE`.
