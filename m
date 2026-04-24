From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Fri, 24 Apr 2026 18:05:06 +0000
Message-ID: <506793.c4315286829@nixpkgs.nixlore.dev>
In-Reply-To: <506793@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#issuecomment-4315286829
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found one more improvement for Darwin, implemented in latest commit:

| metric | diff | pct |
|---|--:|--:|
| list.concats | −4,620 | **−20.4%** |
| list.bytes | −99,112 | **−9.6%** |
| list.elements | −12,389 | **−9.6%** |
| nrPrimOpCalls | −3,696 | −2.8% |
| nrThunks | −4,259 | −1.0% |
| nrLookups | −900 | −0.9% |
| envs.number | −924 | −0.5% |
| values.number | −4,259 | −0.4% |
| gc.totalBytes | −191,013 | −0.3% |
