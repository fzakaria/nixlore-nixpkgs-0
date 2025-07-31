From: "zvictor" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-monitor: init at 3.1.0
Date: Thu, 31 Jul 2025 10:38:20 +0000
Message-ID: <429746.c3139419304@nixpkgs.nixlore.dev>
In-Reply-To: <429746@nixpkgs.nixlore.dev>
References: <429746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429746#issuecomment-3139419304
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you guys for continuing the work on this.

Here is the latest version I was running locally, just for comparison:

```nix
{
  lib,
  python3Packages,
  fetchFromGitHub,
}:

python3Packages.buildPythonApplication rec {
  pname = "claude-usage-monitor";
  version = "3.1.0-unstable-2025-07-23";

  format = "pyproject";

  src = fetchFromGitHub {
    owner = "Maciek-roboblog";
    repo = "Claude-Code-Usage-Monitor";
    rev = "06f0fe11e694b8619f63f8b0db10dbdc5e7e5a44";
    hash = "sha256-nslTn0I7vZKGG7W6V1RDhOqQ2nkMZACvx1R9xSAw5MI=";
  };

  nativeBuildInputs = with python3Packages; [
    hatchling
    setuptools
  ];

  propagatedBuildInputs = with python3Packages; [
    numpy
    pydantic
    pydantic-settings
    pytz
    pyyaml
    rich
  ];

  # Tests require Claude API access and local data files
  doCheck = false;

  pythonImportsCheck = [
    "claude_monitor"
  ];

  meta = with lib; {
    description = "Real-time terminal monitoring tool for Claude AI token usage";
    longDescription = ''
      Claude Monitor is a real-time terminal application that tracks Claude AI token
      usage by reading local usage data files. It provides live monitoring of token
      consumption, burn rate analysis, and usage predictions without requiring
      external API access or network connectivity.

      The tool reads usage metadata from local JSONL files that Claude Desktop
      automatically creates, ensuring privacy by only accessing usage statistics
      rather than conversation content.
    '';
    homepage = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor";
    changelog = "https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor/blob/main/CHANGELOG.md";
    license = licenses.mit;
    maintainers = with maintainers; [ ];
    mainProgram = "claude-monitor";
    platforms = platforms.unix;
  };
}
```

Yours look simpler-better.
