From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Mon, 14 Sep 2026 12:19:46 +0000
Message-ID: <547171.c5663785214@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-5663785214
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we cannot detect if a generator without dependents (a root generator) fails regenerating.

To solve this we could instead do:

Before generating, delete the metadata file, after it finished generating update the secret with a meta file containing a transaction ID. 

```
if secret.meta is None then stale()
```

- Dependent secrets can detect staleness because they track their parent transaction id in their meta file.

```
if parent.tid != secret.tid then stale()
```
