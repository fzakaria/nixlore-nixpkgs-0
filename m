From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Tracking] Nixpkgs manual browser performance
Date: Mon, 02 Mar 2026 12:36:34 +0000
Message-ID: <495817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495817
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening the Nixpkgs manual (https://nixos.org/manual/nixpkgs/stable/) can be quite slow, especially on the first load.

# Background
The Nixpkgs manual is the central piece of documentation for Nixpkgs. Loading it should be snappy as many users would like to reference it frequently and quickly while working on Nixpkgs.

# Observations

## Personal User Experience
- Firefox:  It takes 3-5 seconds for the first text to be visible, followed by a jump to another section in case an anchor was the link target. Complete page load time is approx 10 seconds.
- Chromium: Overall load time was faster and content is visible quicker, but it still takes multiple seconds until the page is fully loaded.

## Browser Performance Tools
Performance testing on both Firefox and Chromium (including Lighthouse) reveals the following issues:
- Significant time is spent due to AnchorJS adding anchor links to every heading, rewriting essentially the entire page once its loaded.
- We use highlightjs to highlight all code snippets upon page load. "All" means that every single snippet, no matter whether it is visible or not, is rewritten by highlightjs using  tags.
- Due to the use of Roboto as a font, page load depends on the font file being loaded and all content will need to reflow afterwards due to different font metrics compared to the perhaps initally used fallback font.

# Suggested Improvements

- [ ] #494150 Replace AnchorJS with generating the anchor links at build time. Benefit: Completely static anchor links without JS dependency. Downside: Slightly increased size of the HTML document.
- [ ] (PR WIP) Replace highlightjs with generating already highlighted snippets at build time using [Pygments](https://pygments.org). Benefit: Completely static code snippets without JS dependency. Downside: Slightly inceased size of the HTML document.
- [ ] (PR WIP) Use preload link in the generated HTML <head> to ensure a HTTP GET for Roboto is fired off early by the browser.
- [ ] (PR WIP) Generate a CSS fallback font entry for Roboto with matching metrics to allow the browser to replace the fallback font with Roboto without reflowing the entire document.

## Discussion
Some of the suggestions would lead to slightly increased file size. However, the document is already very big for HTML standards, so HTTP compression is a no-brainer anyways. If total size is a concern, a better solution would be generating a multi-page (e.g. one-page-per-chapter) version of the manual.

I am looking forward to comments and further ideas.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495817
