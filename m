From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.4.16 -> 2.4.18
Date: Sun, 26 Apr 2026 11:51:08 +0000
Message-ID: <512919.r4176875198@nixpkgs.nixlore.dev>
In-Reply-To: <512919@nixpkgs.nixlore.dev>
References: <512919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512919#pullrequestreview-4176875198
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: The pull request at hand also contains [this updates](https://github.com/NixOS/nixpkgs/pull/510936).

Unfortunatelly, `cups.tests` still **fail**, still due to a timeout.

From what I tested, the reason for the failure is different this time: [The previous update failed due to segfaults](https://github.com/NixOS/nixpkgs/pull/510936#issuecomment-4274079545), while cups now complains about empty files:

```
client # [   12.437145] cupsd[1175]: [Job 1] temp file (object 13 0, offset 16525): empty object treated as null
client # [   12.628838] cupsd[1175]: [Job 1] No pages were found.
client # [   12.631772] cupsd[1175]: [Job 1] Hint: Try setting the LogLevel to "debug" to find out more.
client # [   16.561551] cupsd[1175]: [Job 1] Unable to add document to print job.
client # [   16.575516] cupsd[1175]: [Job 1] Hint: Try setting the LogLevel to "debug" to find out more.
client # [   16.576611] cupsd[1175]: DeskjetRemote root 1 [26/Apr/2026:11:01:06 +0000] total 0 - localhost penguin.pdf - -
client # [   16.577821] cupsd[1175]: [Job 1] Backend ipp returned status 4 (stop printer)
client # [   16.578989] cupsd[1175]: [Job 1] Printer stopped due to backend errors; please consult the syslog file for details.
```

I suspect a relation to https://github.com/OpenPrinting/cups/issues/1557

I'm not sure what to do: This update would cause a regression, but the update also fixes a vulnerability.
