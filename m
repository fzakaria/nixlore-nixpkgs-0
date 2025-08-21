From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: parallelize checkout of multiple commits on tmpfs
Date: Thu, 21 Aug 2025 12:10:31 +0000
Message-ID: <435526.c3210341557@nixpkgs.nixlore.dev>
In-Reply-To: <435526@nixpkgs.nixlore.dev>
References: <435526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435526#issuecomment-3210341557
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, that might be different when we update `ci/pinned.json` and run all the other Nix/Lix versions. But that happens so infrequently that even if we were swapping there and taking a minute more or so, it wouldn't be a big concern. I'll still do a test to see - maybe we need to lower the chunkSize a tad for these. Otherwise the performance comparison we do there as well, doesn't make much sense anymore.

Here's a run of that:

<h1>Lix/Nix version comparison</h1>
<table><tr><th>Version</th><th>aarch64-linux</th><th>aarch64-darwin</th><th>x86_64-linux</th><th>x86_64-darwin</th></tr><tr><td>lixPackageSets.git.lix</td><td>107</td><td>76</td><td>129</td><td>81</td></tr><tr><td>lixPackageSets.lix_2_91.lix</td><td>108</td><td>77</td><td>120</td><td>80</td></tr><tr><td>lixPackageSets.lix_2_92.lix</td><td>111</td><td>73</td><td>114</td><td>77</td></tr><tr><td>lixPackageSets.lix_2_93.lix</td><td>110</td><td>82</td><td>134</td><td>82</td></tr><tr><td>nixVersions.git</td><td>103</td><td>71</td><td>109</td><td>71</td></tr><tr><td>nixVersions.nix_2_24</td><td>135</td><td>112</td><td>155</td><td>114</td></tr><tr><td>nixVersions.nix_2_28</td><td>139</td><td>113</td><td>150</td><td>109</td></tr><tr><td>nixVersions.nix_2_29</td><td>133</td><td>111</td><td>141</td><td>109</td></tr><tr><td>nixVersions.nix_2_30</td><td>99</td><td>70</td><td>109</td><td>72</td></tr></table>

*Evaluation time in seconds without downloading dependencies.*

*:warning: Job did not report a result.*

*:x: Job produced different outpaths than the target branch.*

---

No problem at all, Eval is not slower. It's not faster either. Comparison here: https://github.com/NixOS/nixpkgs/pull/427724#issuecomment-3172050575

Since this measures the time the eval *inside* the sandbox takes, I assume the observation of Eval being potentially faster on tmpfs mostly happens *outside* the sandbox, aka when Nix goes through the whole repo to calculate the outpath for the eval result, before it checks cachix for it.

---

I did observe swapping for this run, but mostly around 1,3 GB (for the memory worst-case scenario, aka older Lix versions). That matches the 4 checkouts nicely - I think what happens is, that the tmpfs is actually pushed to swap first, which is entirely fine. So nix still has all the memory to do Eval.
