From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Thu, 20 Aug 2026 11:50:45 +0000
Message-ID: <547171.r4981907920@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#pullrequestreview-4981907920
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I saw many issues in this PR, many attributed to a lack of unit and integration testing. The code has not been designed with testing in mind so non interactive invocations are not possible (e.g. setting prompts automatically). 
The biggest architectural problem right now is that this is a database interface, with CRUD operations, but the backends are not receiving enough information to be able to do rollback. so right now if a generate secret fails, it will leave the secret database in a broken state.
