From: "aalquwayfili" <aalquwayfili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: langgraph-cli[inmem] blocked by closed-source dependency langgraph-runtime-inmem
Date: Fri, 01 Aug 2025 22:27:16 +0000
Message-ID: <430234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430234
X-GitHub-Login: aalquwayfili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to add `langgraph-cli[inmem]` to nixpkgs, but it requires `langgraph-runtime-inmem` which is **only available on PyPI** and **not open-sourced** on GitHub.

## Problem Details
- `langgraph-runtime-inmem` is a closed-source package
- No source code available in `langchain-ai/langgraph` repository
- No separate GitHub repository exists
- Creates significant supply-chain risks for nixpkgs

## Supply Chain Risks
1. **Security**: Cannot audit source code for vulnerabilities
2. **Transparency**: Cannot verify what the package does
3. **Maintenance**: Single point of failure (PyPI only)
4. **Compliance**: Violates nixpkgs preference for open-source packages

## Investigation Results
- GitHub Repository Search: 0 results for `langgraph-runtime-inmem`
- GitHub Code Search: 313 results (mostly references in requirements.txt)
- Package exists only as PyPI distribution, not as open source

## Questions for Nixpkgs Community
1. How should we handle closed-source dependencies like this?
2. Are there alternative approaches for `langgraph-cli[inmem]`?
3. Should we proceed with warnings or block the package entirely?

## Related Links
- **Original LangGraph issue**: https://github.com/langchain-ai/langgraph/issues/5802
- PyPI package: https://pypi.org/project/langgraph-runtime-inmem/
- LangGraph repository: https://github.com/langchain-ai/langgraph

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430234
