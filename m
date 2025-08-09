From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/eval: compare eval consistency and performance between Lix / Nix versions
Date: Sat, 09 Aug 2025 19:23:15 +0000
Message-ID: <427724.c3172050575@nixpkgs.nixlore.dev>
In-Reply-To: <427724@nixpkgs.nixlore.dev>
References: <427724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3172050575
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `pull_request` workflow currently doesn't run, yet - and I have no idea why. It fails with an obscure error: https://github.com/NixOS/nixpkgs/actions/runs/16850915977. I had seen this in a different PR already, but wasn't able to fix it, yet. All of this works fine in my fork.

A rebase after merging #432286 helped: The workflow is running now. The results will be visible here: https://github.com/NixOS/nixpkgs/actions/runs/16852783378?pr=427724.

Copied the resulting table here:

<h1>Lix/Nix version comparison</h1>
<table><tr><th>Version</th><th>aarch64-linux</th><th>aarch64-darwin</th><th>x86_64-linux</th><th>x86_64-darwin</th></tr><tr><td>lixPackageSets.git.lix</td><td>:warning:</td><td>:warning:</td><td>:warning:</td><td>:warning:</td></tr><tr><td>lixPackageSets.lix_2_91.lix</td><td>112</td><td>78</td><td>133</td><td>77</td></tr><tr><td>lixPackageSets.lix_2_92.lix</td><td>108</td><td>75</td><td>120</td><td>78</td></tr><tr><td>lixPackageSets.lix_2_93.lix</td><td>111</td><td>81</td><td>127</td><td>85</td></tr><tr><td>nixVersions.git</td><td>103</td><td>70</td><td>104</td><td>70</td></tr><tr><td>nixVersions.nix_2_24</td><td>145</td><td>116</td><td>149</td><td>113</td></tr><tr><td>nixVersions.nix_2_28</td><td>135</td><td>110</td><td>150</td><td>116</td></tr><tr><td>nixVersions.nix_2_29</td><td>147</td><td>109</td><td>151</td><td>114</td></tr><tr><td>nixVersions.nix_2_30</td><td>97</td><td>71</td><td>107</td><td>71</td></tr></table>

*Evaluation time in seconds without downloading dependencies.*

*:warning: Job did not report a result.*

*:x: Job produced different outpaths than the target branch.*

---

`lixPackageSets.git.lix` is currently still broken. It was fixed in #424775, but that's not available in the channel / pin, yet.

The reported times are lower than these in https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3114392727, because we're not including the download of dependencies. We're also not including the attrpath generation step, but only the outpath step (this could be improved on in the future).
